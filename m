From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/etesync-dav: init module
Date: Tue, 28 Jul 2020 21:59:19 +0000
Message-ID: <83479.c665305142@nixpkgs.nixlore.dev>
In-Reply-To: <83479@nixpkgs.nixlore.dev>
References: <83479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83479#issuecomment-665305142
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Valodim Thanks for having a look and making some suggestions!

> However, I wondered one thing: Is setup for non-local access really a use case we want to support in this module? etesync-dav is intended to be run as a local proxy, so that the dav client becomes the actual cryptographic endpoint, to make things "end to end".
There are a bunch of options in this module (openFirewall, sslCertificate, sslCertificateKey, host) that don't fit this idea. Do either of you use etesync-dav in this way, personally?

That's a good point - it's something I hadn't considered. I certainly don't use etesync-dav this way, but I'm not sure we should lump all of those options into the "non-local access" bucket. SSL is properly supported by etesync-dav and it seems like it might make sense for us to support it too. [In the windows instructions](https://github.com/etesync/etesync-dav/blob/master/win10-instructions.md#setup-ssl) it's mentioned that some clients won't work without SSL configured. Although Windows-specific instructions are irrelevant to us, I could foresee other clients having the same quirk.

> As a concrete proposal for discussion: We could drop those options listed above in favor of a generic settings one, which is passed straight into the environment. That gives flexibility to folks with any use case, but also avoids having more than half the options of this module in the "not really the intended way of using it" bucket.

If we decide to keep the SSL options, then it's really just `host` and `openFirewall` that could potentially be eliminated. If non-local use is, as you say "not really the intended way of using it", then I think `openFirewall` can be dropped. It's also easy for users to work around if they do end up needing it. I'm not sure which local-only use cases would require changing `host`, but I'm not certain that there aren't any, and it's a one-liner that sets an env var, so supporting it is easy. My inclination would be to leave it.

What do you think?
