From: "eternaleye" <eternaleye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam module: enable pam_keyinit.so by default
Date: Fri, 02 Mar 2018 20:19:03 +0000
Message-ID: <30333.c370040867@nixpkgs.nixlore.dev>
In-Reply-To: <30333@nixpkgs.nixlore.dev>
References: <30333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30333#issuecomment-370040867
X-GitHub-Login: eternaleye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@obadz Sorry I took so long to reply - that is correct, I think this should not be merged.

The issue is that this exposes shared, mutable, security-relevant state (the keyring) to all PAM sessions.

In addition, the issue with ecryptfs and bcachefs was [fixed upstream](https://github.com/systemd/systemd/pull/8172); as a result, the next release of systemd (v238) will make this workaround superfluous.
