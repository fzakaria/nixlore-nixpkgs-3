From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchurl "name" can be a little surprising when the url has parameters
Date: Mon, 18 May 2020 00:26:14 +0000
Message-ID: <88039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88039
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
[This patch](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/attr/default.nix#L18) for attr gets named after its URL parameter:

> copying path '/nix/store/6afjbhgxgl3jrwiwackzslkjcn0bhd1z-?id=14adc898a36948267bfe5c63b399996879e94c98' from 'https://cache.nixos.org'...

This, in turn, freaks people out a little. As soon as I saw it, I remembered someone mentioning it in #nixos a few days ago: https://logs.nix.samueldr.com/nixos/2020-05-13#1589349075-1589349302;

I mentioned this in #nixos myself, and clever added the following:
> 19:04           clever | abathur: ah, the nix function just grabs whatever is after the last / and uses that as a name
> 19:05           clever | abathur: it should probably have a name= added to the fetchurl, to make it cleaner, and/or use fetchpatch

I assume clever is correct that these would "fix" the odd name here, but I wanted to open a general/broad issue first since it isn't obvious to me whether the fetchurl naming should change.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/88039
