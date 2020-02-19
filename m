From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Merge pull request #80542 from xfix/acme-fix-a-example-com-test
Date: Wed, 19 Feb 2020 16:34:59 +0000
Message-ID: <80542.c588313924@nixpkgs.nixlore.dev>
In-Reply-To: <80542@nixpkgs.nixlore.dev>
References: <80542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80542#issuecomment-588313924
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks but as noted in the original PR https://github.com/NixOS/nixpkgs/pull/77578#issuecomment-584006803

this is a bit of a hack and not a sustainable fix. We shouldn't be adding dependencies to the test that aren't present in the actual code (Except for the `.target` probes )

Was the test actually failing on Hydra for `a.example.com` or did you copy it over because it was there for `b.example.com` too ? 

Anyhow lets merge this for now. but lets open an issue that we should stabilise either the tests, or fix the root cause in the `acme` module.

cc @flokli
