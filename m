From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kubernetes control-plane-online won't start... again
Date: Mon, 06 May 2019 08:42:21 +0000
Message-ID: <60687.c489548980@nixpkgs.nixlore.dev>
In-Reply-To: <60687@nixpkgs.nixlore.dev>
References: <60687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60687#issuecomment-489548980
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@srhb I feel that the insecure flag would be an ok and pragmatic solution. However, we should be able to set `CURL_CA_BUNDLE=${cfg.caFile or ""}` or similar. We can expect users that do custom PKI to manually set `services.kubernetes.caFile`. However, I think the most worrisome here is that the kubernetes test does not capture the error - as you mention. We have to sort of out the dependencies such that a failing control-plane-online service/target doesn't look like a success.
