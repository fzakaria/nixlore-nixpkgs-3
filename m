From: "joelthompson" <joelthompson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vault: 0.6.5 -> 0.7.2 with service
Date: Tue, 27 Jun 2017 13:48:37 +0000
Message-ID: <26130.c311363675@nixpkgs.nixlore.dev>
In-Reply-To: <26130@nixpkgs.nixlore.dev>
References: <26130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26130#issuecomment-311363675
X-GitHub-Login: joelthompson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A question to security experts: should the daemon run as root (as now) or a vault user should be created for it ?

HashiCorp [recommends](https://www.vaultproject.io/docs/guides/production.html) NOT running as root:

> **Don't run as root.** Vault is designed to run as an unprivileged user, and there is no reason to run Vault with root or Administrator privileges. Running Vault as a regular user reduces its privilege. Configuration files for Vault should have permissions set to restrict access to only the Vault user.

However, if you do run as non-root, you either need to `disable_mlock` in the config or set the ipc_lock capability. See the [disable_mlock documentation](https://www.vaultproject.io/docs/configuration/index.html#disable_mlock)
