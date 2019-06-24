From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: option request: services.baloo.enable
Date: Mon, 24 Jun 2019 08:26:48 +0000
Message-ID: <63489.c504911461@nixpkgs.nixlore.dev>
In-Reply-To: <63489@nixpkgs.nixlore.dev>
References: <63489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63489#issuecomment-504911461
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the longest time, I have been using baloo running as a systemd user service because the older baloo versions had a tendency to run wild and it was quite convenient to be able to definitely kill it.

The problem is that the running of various KDE subsystems is all set up in ksystemsettings5. So if you were to run it as a systemd user service, you wouldn't have a way to disable it again from inside KDE. 

There is some work under way to have ```ksmserver``` use systemd user services and when that happens, this will be much easier to expose properly as a nixos option.
