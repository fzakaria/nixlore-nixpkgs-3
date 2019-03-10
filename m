From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang does not add executable rights to an existing output file on macOS
Date: Sun, 10 Mar 2019 08:16:42 +0000
Message-ID: <57120.c471257142@nixpkgs.nixlore.dev>
In-Reply-To: <57120@nixpkgs.nixlore.dev>
References: <57120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57120#issuecomment-471257142
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that this code has a filesystem check for hfs which fails on my macOS machine because it's the new apfs fs.
Because of this outputIsMappableFile is false and the code uses open were the permissions are not changed if the file already existed. (https://github.com/tpoechtrager/cctools-port/blob/f53c6186393915ba9bff287f18769f9e14ec02e6/cctools/ld64/src/ld/OutputFile.cpp#L2864)

I wrote the following code to verify the fs type problem.
```
#include <string.h>
#include <sys/types.h>
#include <sys/stat.h>
#include <unistd.h>
#include <sys/param.h>
#include <sys/mount.h>
#include <stdio.h>

int main()
{
        struct stat stat_buf;
        if (stat("/tmp/executableTest", &stat_buf) != -1) {
                if (stat_buf.st_mode & S_IFREG) {
                        printf("Normal file\n");
                        struct statfs fsInfo;
                        if ( statfs("/tmp/executableTest", &fsInfo) != -1 ) {
                                if ( strcmp(fsInfo.f_fstypename, "hfs") == 0) {
                                        printf("Output is mappable file\n");
                                } else {
                                        printf("Not hfs fs: %s\n", fsInfo.f_fstypename);
                                }
                        } else {
                                printf("Output is not a mappable file\n");
                        }
                } else {
                        printf("Not a normal file\n");
                }
        } else {
                printf("Can not stat file\n");
        }
}
```
The system linker clearly must have different code.
Nix really needs to switch to the system packages otherwise those kind of problems will continue to popup.
