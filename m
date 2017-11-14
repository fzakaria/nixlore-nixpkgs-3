From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pam_ssh_agent_auth allowing users to define own ssh pubkey
Date: Tue, 14 Nov 2017 10:28:48 +0000
Message-ID: <31611.c344214222@nixpkgs.nixlore.dev>
In-Reply-To: <31611@nixpkgs.nixlore.dev>
References: <31611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31611#issuecomment-344214222
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The authorized_keys paths should probably be configurable anyway but the default is pretty bad. I think we should just remove the `~` paths. This breaks backward-compatibility but I'm not sure how to disable `allow_user_owned_authorized_keys_file` after reading the man page.

This is also probably worth a CVE. Opinions? /cc @grahamc
