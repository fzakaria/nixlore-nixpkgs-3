From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] config.sound: Disable sound by default
Date: Thu, 22 Feb 2018 19:51:48 +0000
Message-ID: <35319.c367800246@nixpkgs.nixlore.dev>
In-Reply-To: <35319@nixpkgs.nixlore.dev>
References: <35319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35319#issuecomment-367800246
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't notice this PR until now. I have the competing proposal here: #35355 

Technical suggestions:

1. Try using mkDefault so the manual isn't rebuilt whenever services.xserver.enable is. (Maybe academic for this particular option, but still.)
2. I think even this change should be only if versionAtLeast stateVersion "18.03"

(And of course I prefer the simplicity of just completely disabling sound by default and putting it in the example config, that's why #35355 .)
