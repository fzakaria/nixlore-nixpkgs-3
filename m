From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ddclient with ssl = true fails to connect
Date: Thu, 14 Jul 2016 15:39:22 +0000
Message-ID: <16914.c232702972@nixpkgs.nixlore.dev>
In-Reply-To: <16914@nixpkgs.nixlore.dev>
References: <16914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16914#issuecomment-232702972
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am replying from Vietnam, with my smartphone, so please excuse terseness.

This error alone can mean many things.

It could happen that the certificate _is_ invalid. Have you tried to access the underlying HTTPS URL ?

Now, the issue could be related to changes in providing the default trust store location. You can read the PR and issues related to that. You posted into one I think.

I assume you use NixOS.

Could you check that
1. You can reproduce the issue when running the service command in a shell (use systemd cat ddclient... )
2. Verify the server certificate using openssl directly (use the openssl command and a good search engine _smile_)

If, as I expect, you get the error with 1 but not with 2, then some perl module in the use chain is trying to outsmart another.

could you also report all the environment variables containing SSL ? Like `env | grep SSL` ?
