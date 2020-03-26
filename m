From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/opendkim: Deprecate configFile in favor of settings option
Date: Thu, 26 Mar 2020 21:56:34 +0000
Message-ID: <82379.c604707287@nixpkgs.nixlore.dev>
In-Reply-To: <82379@nixpkgs.nixlore.dev>
References: <82379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82379#issuecomment-604707287
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You raise some valid points. Currently some modules already have a `configFile` (or equivalent) option and they document that using that option will nullify certain other options. I don't see any material difference between a `configFile` nullifying module options or `settings` values - it just needs to be documented. I worry removing the `configFile` mostly just makes the escape hatch harder.

Just a quick idea off the top of my head, but for bonus points modules could add `assertions` if users have set the `configFile` option as well as setting options which are ignored in that case.
```
assertions = [
  { assertion = cfg.settings != defaultSettings -> cfg.configFile == configFile;
    message = ''
      You specified both a custom config so `settings` will be ignored.
    '';
  }
];
```

Or something like that. Maybe that is overboard, though.
