From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: supplicant service doesn't restart on resume
Date: Thu, 06 Dec 2018 07:52:15 +0000
Message-ID: <51582.c444780064@nixpkgs.nixlore.dev>
In-Reply-To: <51582@nixpkgs.nixlore.dev>
References: <51582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51582#issuecomment-444780064
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess `wpa_supplicant`-level correct approach could be `wpa_cli reassociate` (then again, if you suspend and resume in the same place relatively quickly — folding the laptop and going to the next office, for example — it would be better to do nothing; but reassociate is not much worse if the coverage is good, and I don't think we can distinguish to cases cheaply).
