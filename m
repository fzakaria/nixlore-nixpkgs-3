From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] jetbrains.* 2019.2.* -> 2019.3
Date: Mon, 02 Dec 2019 18:36:19 +0000
Message-ID: <73879.c560523784@nixpkgs.nixlore.dev>
In-Reply-To: <73879@nixpkgs.nixlore.dev>
References: <73879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73879#issuecomment-560523784
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the [jetbrains-jdk release files](https://bintray.com/jetbrains/intellij-jbr/) by stripping `download_file` from the bintray URLs in `fetchurl`. The files for the 520.11 release can be found under
 - [jbrsdk11-linux-x64](https://bintray.com/jetbrains/intellij-jbr/jbrsdk11-linux-x64/520.11#files) and
 - [jbrsdk11-osx-x64](https://bintray.com/jetbrains/intellij-jbr/jbrsdk11-osx-x64/520.11#files).

For macOS the OpenJDK version has changed from 11.0.2 to 11.0.4 so the download URL for `x86_64-darwin` should be changed to:

    https://bintray.com/jetbrains/intellij-jdk/download_file?file_path=jbrsdk-11_0_4-osx-x64-b${version}.tar.gz

You can get the [`sha256` values](https://github.com/NixOS/nixpkgs/blob/492be34fc98b5a119ccb014df2cf0848838a9ad6/pkgs/development/compilers/jetbrains-jdk/default.nix#L15) by running:

```bash
# Linux
nix-prefetch-url 'https://bintray.com/jetbrains/intellij-jbr/download_file?file_path=jbrsdk-11_0_4-linux-x64-b520.11.tar.gz'
# macOS
nix-prefetch-url 'https://bintray.com/jetbrains/intellij-jbr/download_file?file_path=jbrsdk-11_0_4-osx-x64-b520.11.tar.gz'
```
