From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vlc: shrink runtime closure size by removing CONFIGURE_LINE
Date: Sun, 28 Oct 2018 01:04:49 +0000
Message-ID: <49315.c433667811@nixpkgs.nixlore.dev>
In-Reply-To: <49315@nixpkgs.nixlore.dev>
References: <49315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49315#issuecomment-433667811
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a bit of digging, we can also shrink the closure size by patching some error messages that reference the Qt development headers. With the latest commit, we have:

```
/nix/store/4dpp6igacx29yj9jz2cl9kkyhnbp0l5i-vlc-3.0.4	  652923328
```

Or about 623MiB, which is just about half of the original size!

@joachifm - The build times appears to time out, but I can confirm that it works locally on NixOS 18.09 - the build (including the new commit) succeeds and VLC starts successfully.
