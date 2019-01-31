From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchFromGitHub output changed -- cannot build lua-mode
Date: Thu, 31 Jan 2019 07:08:52 +0000
Message-ID: <54641.c459239704@nixpkgs.nixlore.dev>
In-Reply-To: <54641@nixpkgs.nixlore.dev>
References: <54641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54641#issuecomment-459239704
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that I experience the same thing.

I tried diffing the two sources:
```
diff --brief -Nr /nix/store/7kw98xzwm0l6dqqmk32x8xpyc82f03y1-source /nix/store/sc08qxggk9nwj730s20yz8q81d7gfjgy-source
```

```
git diff --no-index /nix/store/7kw98xzwm0l6dqqmk32x8xpyc82f03y1-source /nix/store/sc08qxggk9nwj730s20yz8q81d7gfjgy-source
```

But it doesn't show any difference. However, I am not 100% sure if the diff command is doing the correct thing
