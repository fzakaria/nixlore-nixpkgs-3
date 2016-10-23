From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] New: drone (drone.io)
Date: Sun, 23 Oct 2016 08:37:20 +0000
Message-ID: <17726.c255576148@nixpkgs.nixlore.dev>
In-Reply-To: <17726@nixpkgs.nixlore.dev>
References: <17726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17726#issuecomment-255576148
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@avnik as @grahamc mentioned (thanks for pointing it out!), you could add something like that:

```
  postInstall = stdenv.lib.optionalString stdenv.isDarwin
    "install_name_tool -delete_rpath $out/lib -add_rpath $bin $bin/bin/drone";
```

and it would work. I have just tested it on my OS X 10.11.6 installation
