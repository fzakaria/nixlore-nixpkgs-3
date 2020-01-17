From: "fasheng" <fasheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Headers not linked from glibc-dev during buildFHSUserEnv
Date: Fri, 17 Jan 2020 03:44:57 +0000
Message-ID: <59745.c575451615@nixpkgs.nixlore.dev>
In-Reply-To: <59745@nixpkgs.nixlore.dev>
References: <59745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59745#issuecomment-575451615
X-GitHub-Login: fasheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar issue here, and found out we could use `pkgname.dev` instead in buildFHSDevEnv to fix it:
```nix
buildFHSUserEnv {                                                                                                                                                             
  targetPkgs = pkgs: with pkgs; [                                                                                                                                                        
    pkgconfig                                                                                                                                                                            
    openssl.dev
  ];
}
```
