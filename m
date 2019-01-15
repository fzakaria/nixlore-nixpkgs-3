From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add pam_nologin.so by default
Date: Tue, 15 Jan 2019 15:11:10 +0000
Message-ID: <53989.c454426086@nixpkgs.nixlore.dev>
In-Reply-To: <53989@nixpkgs.nixlore.dev>
References: <53989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53989#issuecomment-454426086
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked Ubuntu, and the answer is no. pam_nologin.so is neither part of the /etc/pam.d/common-* files, nor is it part of _all_ services. But it is part of /etc/pam.d/{login,ssh,gdm-*,...}. For example, /etc/pam.d/runuser does not even include common-auth.
