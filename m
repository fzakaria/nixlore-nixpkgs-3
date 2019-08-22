From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubeless: init at 1.0.4
Date: Thu, 22 Aug 2019 08:12:53 +0000
Message-ID: <66720.r278248962@nixpkgs.nixlore.dev>
In-Reply-To: <66720@nixpkgs.nixlore.dev>
References: <66720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66720#pullrequestreview-278248962
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the contribution!

If you add something like:

```
  buildFlagsArray = ''
    -ldflags=
      -X github.com/kubeless/kubeless/pkg/version.Version=${version}
  '';
```

`kubeless version` will display the correct version instead of an empty string. :)
