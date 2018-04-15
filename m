From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kerberos authentication in Firefox does not work because libgssapi_krb5.so.2 is not found
Date: Sun, 15 Apr 2018 04:13:40 +0000
Message-ID: <15159.c381378886@nixpkgs.nixlore.dev>
In-Reply-To: <15159@nixpkgs.nixlore.dev>
References: <15159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15159#issuecomment-381378886
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if that's the same issue, but I was fighting with firefox lack of kerberos support for several hours, and what fixed it for me is:

1. I installed krb5Full.dev instead of heimdalFull implementation of kinit / klist.
2. I also set network.negotiate-auth.delegation-uris and network.negotiate-auth.trusted-uris in about:config to reflect my domain (.redhat.com).

Note that I *haven't* overridden network.negotiate-auth.gsslib. BTW I also have:

  nixpkgs.config.firefox = {
   gssSupport = true;
  };

and I install 'firefox-wrapper' not 'firefox' (not sure if that's important).
