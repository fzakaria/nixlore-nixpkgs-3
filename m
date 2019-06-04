From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: azure-keyvault: init at 1.1.0
Date: Tue, 04 Jun 2019 20:02:39 +0000
Message-ID: <62666.c498821392@nixpkgs.nixlore.dev>
In-Reply-To: <62666@nixpkgs.nixlore.dev>
References: <62666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62666#issuecomment-498821392
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See #60435, it's in the queue. I think it's just halted due to it's size.

Also, you'll want to remove these for python3:
```
echo "__import__('pkg_resources').declare_namespace(__name__)" >> "$out/lib/${python.libPrefix}"/site-packages/azure/__init__.py
```
Otherwise you can't use other other azure packages with each other. See PEP420 for more details.
