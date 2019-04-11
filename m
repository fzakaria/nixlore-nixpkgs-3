From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Script created by writeScript run at build time
Date: Thu, 11 Apr 2019 11:45:05 +0000
Message-ID: <59299.c482081190@nixpkgs.nixlore.dev>
In-Reply-To: <59299@nixpkgs.nixlore.dev>
References: <59299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59299#issuecomment-482081190
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/a4c15f1b35016e2ee74f2477ccca350bc7407475/pkgs/build-support/trivial-builders.nix#L119

Should that line be:

```
writeScript = name: text: writeTextFile {inherit name text; destination="/bin/${name}"; executable = true;};
```

That is, the script should be put under `bin`. That's what the example is saying how it works but as far as I can see, it isn't.
