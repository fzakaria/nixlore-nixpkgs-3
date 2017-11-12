From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: atd not starting
Date: Sun, 12 Nov 2017 13:50:38 +0000
Message-ID: <31485.c343738665@nixpkgs.nixlore.dev>
In-Reply-To: <31485@nixpkgs.nixlore.dev>
References: <31485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31485#issuecomment-343738665
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The service module _does_ create /var/spool/{atjobs,atspool} and chmod it. Just tested on a nixos demo VM with no /var/spool in the first place.

So yes I'd suspect a conflict with another service module. Do you have services.locate enabled?
