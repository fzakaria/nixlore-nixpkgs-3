From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing "button" in services.xserver.libinput.scrollMethod
Date: Wed, 27 Jun 2018 16:14:46 +0000
Message-ID: <17840.c400736189@nixpkgs.nixlore.dev>
In-Reply-To: <17840@nixpkgs.nixlore.dev>
References: <17840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17840#issuecomment-400736189
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch it should be as simple as:

```diff
      scrollMethod = mkOption {
-type = types.enum [ "twofinger" "edge" "none" ];
+type = types.enum [ "twofinger" "edge" "none" "button" ];
```
