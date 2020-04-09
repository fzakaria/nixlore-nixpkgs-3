From: "igsha" <igsha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i3pystatus: pulseaudio module fails to work due to missing library error
Date: Thu, 09 Apr 2020 07:34:28 +0000
Message-ID: <84744.c611378627@nixpkgs.nixlore.dev>
In-Reply-To: <84744@nixpkgs.nixlore.dev>
References: <84744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84744#issuecomment-611378627
X-GitHub-Login: igsha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a problem https://github.com/fusion809/i3-configs/blob/nixos/.i3/config#L275. You should not use bare `python3` command because it is not provided with `LD_LIBRARY_PATH` pointed to `libpulseaudio`. Instead, use `status_command i3pystatus -c ~/.i3/i3status.py` line. See my MR related to this issue https://github.com/enkore/i3pystatus/pull/400.
Could you try this on your system? Is it fix your problem?
