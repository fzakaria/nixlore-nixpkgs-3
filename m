From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ldap: remove redundant configuration options
Date: Mon, 03 Feb 2020 18:20:57 +0000
Message-ID: <78960.c581547979@nixpkgs.nixlore.dev>
In-Reply-To: <78960@nixpkgs.nixlore.dev>
References: <78960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78960#issuecomment-581547979
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this change I have confirmed that for an account authenticated via `ldap`:
- remote ssh logins work with a password
- remote ssh logins work with a key
- local logins work with a password
- sudo rules work
- `getent passwd username` yields the expected results
- `getent.ldap passwd username` yields the expected results
- **there are no more errors in `journalctl`**

After reading through source code to better understand where these errors might be coming from, combined with the mentioned testing I believe this PR is ready for a merge.
