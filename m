From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Shotcut does not find LADSPA plugins
Date: Thu, 26 Nov 2020 20:11:55 +0000
Message-ID: <47440.c734464028@nixpkgs.nixlore.dev>
In-Reply-To: <47440@nixpkgs.nixlore.dev>
References: <47440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47440#issuecomment-734464028
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

found out why: configure is using `which`, which is not available, and therefore does disable ladspa. Preparing a PR.
