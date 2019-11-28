From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lego: 3.0.2 -> 3.2.0
Date: Thu, 28 Nov 2019 04:48:48 +0000
Message-ID: <74371.r324053573@nixpkgs.nixlore.dev>
In-Reply-To: <74371@nixpkgs.nixlore.dev>
References: <74371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74371#pullrequestreview-324053573
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This works locally, but it looks like there's some internal-only packages getting built and dropped into the `bin` subdirectory.  Could you add the following line?

```
  subPackages = [ "cmd/lego" ];
```

Confirmed that everything builds and runs successfully with that :point_up: addition.
