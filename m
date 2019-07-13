From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pyspark fails: `SyntaxError: invalid syntax`
Date: Sat, 13 Jul 2019 14:24:18 +0000
Message-ID: <64358.c511126000@nixpkgs.nixlore.dev>
In-Reply-To: <64358@nixpkgs.nixlore.dev>
References: <64358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64358#issuecomment-511126000
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also have this problem, ended up with this in my project's `default.nix`:

```
mkShell {
  name = "env";
  buildInputs = [
     # snip
  ];
  SPARK_HOME = "${spark}/lib/spark-2.2.1-bin-without-hadoop";
  PYSPARK_PYTHON = "${python37}/bin/python";
  PYSPARK_DRIVER_PYTHON = "${python37}/bin/python";
}
```

Not sure how to best resolve this in the package though.
