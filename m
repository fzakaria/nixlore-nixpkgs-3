From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm-gtk-greeter: add configuration options for clock format and indicators
Date: Mon, 25 Dec 2017 16:55:36 +0000
Message-ID: <33032.c353880112@nixpkgs.nixlore.dev>
In-Reply-To: <33032@nixpkgs.nixlore.dev>
References: <33032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33032#issuecomment-353880112
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having found no explanation in upstream for the change, I don't know whether to recommend following the upstream defaults, or diverging in order to maintain a consistent NixOS experience.

This pull request takes the former approach, and I think that's fine. The only thing missing is adding  instructions to the release notes `nixos/doc/manual/release-notes/rl-1803.xml`. The example shown in the NixOS module config `["~host" "~spacer" "~clock" "~spacer" "~session" "~language" "~a11y" "~power" ];` restores the indicators perfectly :)

I tested this change in a VM using the indicators shown above and it worked. To be more specific, I tested the *shutdown* and *restart* functionality only, since *hibernate* is not available in my scenario and I don't know what to expect from *suspend*.
