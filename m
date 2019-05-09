From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zmap: init at 2.1.1
Date: Thu, 09 May 2019 20:28:16 +0000
Message-ID: <61048.c491053949@nixpkgs.nixlore.dev>
In-Reply-To: <61048@nixpkgs.nixlore.dev>
References: <61048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61048#issuecomment-491053949
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @worldofpeace as far as I see I addressed all of the review comments except the one with the config file in`/etc`. I'm not sure that's the best solution there, do you have a suggestion?:)

@Ma27 You've addressed all the comments except  https://github.com/NixOS/nixpkgs/pull/61048#discussion_r282561240 https://github.com/NixOS/nixpkgs/pull/61048#discussion_r282652110

I'm think platforms should represent what's supported upstream, `unix` I think, but we can mark it as broken on darwin since we won't be working for that.

And for the config file situation, it depends on how it's intended to be used in NixOS.
For example, it default reading the config from `/etc` and not the bundled one in the prefix is useful if there is a nixos module which just adds it to `environment.systemPackages` and uses `environment.etc` to link the config from within its output.
