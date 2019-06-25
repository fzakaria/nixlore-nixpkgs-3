From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gst-launch-1.0 prints printf usage on run
Date: Tue, 25 Jun 2019 10:41:27 +0000
Message-ID: <63751.c505389168@nixpkgs.nixlore.dev>
In-Reply-To: <63751@nixpkgs.nixlore.dev>
References: <63751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63751#issuecomment-505389168
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have to use `NIX_PROFILES` for the same reason as here: https://github.com/NixOS/nixpkgs/issues/33277#issuecomment-354689755

Not really sure what to do about non-NixOS. Perhaps make the setting of the path conditional on the presence of `NIX_PROFILES` variable and rely on user having to set the variable manually? How else would GStreamer find plugins when there is no global `/usr`? Unless we want to use the plugins installed with apt, but I am not sure our GStreamer will support that since it was compiled with `--prefix=$out` not `--prefix=/usr`.
