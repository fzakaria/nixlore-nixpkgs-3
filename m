From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhparams module: do not recursively remove all directories in the path
Date: Fri, 10 Mar 2017 13:40:08 +0000
Message-ID: <23661.c285671061@nixpkgs.nixlore.dev>
In-Reply-To: <23661@nixpkgs.nixlore.dev>
References: <23661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23661#issuecomment-285671061
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it's possible but still the same issue, eg.:
1. I add `services.nginx = { enable = true; sshDhparam = "${security.dhparams.path}/nginx.pem"; };`
2. It fails as `nginx.pem` doesn't exist
3. I add `security.dhparams.params = { nginx = 3072; };`
4. It now works
5. I look for the MWE of why it didn't work before, and thus do a rollback to the last configuration
6. Last configuration now works, while it didn't before

I don't see a clean way to avoid this. Having `dhparams-init` guarded by an `enable` option means that removing the last element of the `dhparams.params` attrs will naturally require manual user intervention. This being the same as having it enabled iff there is an element in `dhparams.params`, I don't think it's useful to have a separate option for this.

Did I miss your point?
