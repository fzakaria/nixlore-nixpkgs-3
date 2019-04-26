From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pulseaudio equalizer "qpaeq" has missing run-time dependencies
Date: Fri, 26 Apr 2019 08:14:10 +0000
Message-ID: <8384.c486969804@nixpkgs.nixlore.dev>
In-Reply-To: <8384@nixpkgs.nixlore.dev>
References: <8384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8384#issuecomment-486969804
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same here. `qpaeq` needs to be run by 

    python2.withPackages (ppkgs: with ppkgs; [ pyqt5 sip ]);

to start up. Once it does, I notice that there are no pre-defined presets too, which feels odd.
