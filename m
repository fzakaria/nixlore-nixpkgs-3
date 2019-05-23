From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libglvnd broken on darwin
Date: Thu, 23 May 2019 16:53:21 +0000
Message-ID: <61921.c495299207@nixpkgs.nixlore.dev>
In-Reply-To: <61921@nixpkgs.nixlore.dev>
References: <61921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61921#issuecomment-495299207
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's also the minor problem that we would be adding `addOpenGLRunpath` to `nativeBuildInputs` or have boilerplate conditionals there as well. Could we make this less boilerplatey and more declarative? Something like:
```
postFixup = ''
  ${addOpenGLRunpath "lib/*.so"}
'';
```
where this expands to `(true)` on Darwin and this on Linux:
```
(source <shell_file> && addOpenGLRunpath lib/*.so)
```
