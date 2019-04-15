From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brillo: init at 1.4.8
Date: Mon, 15 Apr 2019 07:38:05 +0000
Message-ID: <58173.c483141525@nixpkgs.nixlore.dev>
In-Reply-To: <58173@nixpkgs.nixlore.dev>
References: <58173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58173#issuecomment-483141525
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`brillo -A 0.5` and `brillo -U 0.5` works for me. Do you get an error message or does nothing happen? I have also just realised I've been running wayland and haven't tested it on X 
Edit: `-G` (get current brightness) `-G -m` (get maximum brightness) and `-G -c` (get minimum brightness) also work for me
Edit2: Could you also check your user is part of the `video` group and could you try `brillo -A 0.5 -v 1` to turn on some error messages
Final Edit: `pkexec /nix/store/48bg34xxcrqvizn026r5hvldd50dpcrh-brillo-1.4.4/bin/brillo -A 5 ` also works even when my user is not part of the video group though it would be a lot nicer if I didn't have to specify the full path for this to work
Actual final edit: I could patch the polkit file to not need the full path
