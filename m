From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python: buildPyPIPackage and generated data
Date: Sun, 05 Jun 2016 16:04:16 +0000
Message-ID: <16005.c223821341@nixpkgs.nixlore.dev>
In-Reply-To: <16005@nixpkgs.nixlore.dev>
References: <16005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16005#issuecomment-223821341
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A the time of writing the generated JSON is 80 MB.

Example usage:

```
toolz = buildPyPIPackage {
  name = "toolz";
  buildInputs = with self; [ nose ];
  checkPhase = ''
    nosetests toolz/tests
  '';
};
```

By default it picks the latest version. Optionally a version is passed in. I suppose within Nixpkgs we would always be explicit about the versions.
