From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opensmtpd: 5.4.5p1 -> 5.7.1p1
Date: Sat, 26 Sep 2015 07:48:41 +0000
Message-ID: <9955.c143408086@nixpkgs.nixlore.dev>
In-Reply-To: <9955@nixpkgs.nixlore.dev>
References: <9955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9955#issuecomment-143408086
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, now we patch opensmtpd to read the environment variable `OPENSMTPD_PROC_PATH` and, if set, look there instead of `/nix/store/...-opensmtpd-5.7.1p1/libexec/opensmtpd` for the filters.

The nixos module then takes an extra option for the packages that contain filters (no default due to #10039), and passes that as an environment variable to the smtpd daemon.
