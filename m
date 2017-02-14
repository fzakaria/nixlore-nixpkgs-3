From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Tue, 14 Feb 2017 22:23:40 +0000
Message-ID: <16654.c279855689@nixpkgs.nixlore.dev>
In-Reply-To: <16654@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#issuecomment-279855689
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made a PR to fixup some things: https://github.com/NixOS/nixpkgs/pull/22806.

One more thing remains (which I hope @ixmatus can help with) is the handling of the 'program' attribute.
The option documentation says there is a 'program' attribute, but the example doesn't show it and the option is already an "attrset" (so _where_ to put _that_ attribute?).

For instance, if I want a simple setuid wrapper for dumpcap, is this correct?

```
security.wrappers = {
  dumpcap.program = "dumpcap";
};
```

If so, perhaps we can simply drop the 'program' attribute and use the top level attribute name (relative to the option) itself?
