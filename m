From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] compton/picom: 7.2 -> 7.5
Date: Mon, 02 Dec 2019 21:41:45 +0000
Message-ID: <74831.c560631859@nixpkgs.nixlore.dev>
In-Reply-To: <74831@nixpkgs.nixlore.dev>
References: <74831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74831#issuecomment-560631859
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Commits between 7.2 and 7.5](https://github.com/yshui/picom/compare/v7.2...v7.5) show that the primary change was the rename, with commits addressing a few memory leaks (and some non-functional cleanup).

Assuming the rename is done right (everything still evals? :P), this seems safe to me :).

----

Oh, actually:

* Please rename the directory to reflect the new name (compton -> picom)
* The NixOS module needs to be updated similarly-- both renaming the file and updating to use `pkgs.picom`.
* Please add an alias, so that users of `pkgs.compton` are warned but not broken.
