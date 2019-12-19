From: "azazel75" <azazel75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mdmonitor service in 19.09 is misconfigured and fails to start
Date: Thu, 19 Dec 2019 16:33:38 +0000
Message-ID: <72394.c567563995@nixpkgs.nixlore.dev>
In-Reply-To: <72394@nixpkgs.nixlore.dev>
References: <72394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72394#issuecomment-567563995
X-GitHub-Login: azazel75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>>>>> "Bjørn" == Bjørn Forsman <notifications@github.com> writes:

    >> Maybe a warning that explicitly points out why the service is failing?

    Bjørn> The service says "mdadm: No mail address or alert command -
    Bjørn> not monitoring." right before exiting. Improving on that
    Bjørn> message must be done upstream.

what? The issue here is that a Service I cannot configure via Nix gets
setup without a warning and that causes for a system using mdadm to
appear as degraded. The right thing to do in my opinion is to:

1) add a configuration entry where the service can be disabled
2) In case it's enabled, it will be necessary to fill-in another attr
   for the mail address, at least
