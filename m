From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openldap: Fix quoting of log level
Date: Thu, 07 Mar 2019 19:23:27 +0000
Message-ID: <57020.c470659565@nixpkgs.nixlore.dev>
In-Reply-To: <57020@nixpkgs.nixlore.dev>
References: <57020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57020#issuecomment-470659565
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After reading a bit more, I think the point of the original "-d 0" argument in the nixos module was just to prevent slapd from forking. slapd loglevels are bitfields, so the -d 0 is really a NOP wrt. logging.
