From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes: 1.15.4 -> 1.16.3
Date: Sun, 13 Oct 2019 20:28:38 +0000
Message-ID: <70905.c541456242@nixpkgs.nixlore.dev>
In-Reply-To: <70905@nixpkgs.nixlore.dev>
References: <70905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70905#issuecomment-541456242
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I think what's going on is this:

https://github.com/kubernetes/kubernetes/pull/77167/files#diff-934760ea1a4e195e49bcd10625cf4e46R146-R148

So, the previous behaviour appears to have been to fallback to listen on 127.0.0.1 when the node cannot be looked up in the API by hostname. Now, our mismatch between short/fqdn hostname (in the proxy/apiserver sides respectively) will cause the proxy to fail to start. This is a misconfiguration in our test suite -- the proxy should be set up to query for the fqdn of the node instead of the shortname, since that's how our kubelets are set up to register.
