From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 57: linux-pam-1.3.0: 1 advisory
Date: Sat, 29 Dec 2018 04:23:38 +0000
Message-ID: <52975.c450464496@nixpkgs.nixlore.dev>
In-Reply-To: <52975@nixpkgs.nixlore.dev>
References: <52975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52975#issuecomment-450464496
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ckauhaus - I _think_ this is a false-positive; I believe the patch that caused this was [this one, line 79](https://build.opensuse.org/package/view_file/Linux-PAM/pam/pam-hostnames-in-access_conf.patch?expand=1), which is SUSE-specific. The fixing patch is [this one](https://build.opensuse.org/package/view_file/Linux-PAM/pam/use-correct-IP-address.patch?expand=1), which modifies lines added in the previous patch. NixOS does not apply these patches.
