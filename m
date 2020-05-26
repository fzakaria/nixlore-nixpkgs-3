From: "ConradMearns" <ConradMearns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python - huggingface's neuralcoref for spaCy
Date: Tue, 26 May 2020 00:16:08 +0000
Message-ID: <88910.c633749562@nixpkgs.nixlore.dev>
In-Reply-To: <88910@nixpkgs.nixlore.dev>
References: <88910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88910#issuecomment-633749562
X-GitHub-Login: ConradMearns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am new to Nix and would like to put in the comment myself - but I got stuck.

I cloned nixpkgs and added `nixpkgs/pkgs/development/python-modules/neuralcoref/default.nix`

```nix
{ lib
, buildPythonPackage
, fetchPypi
, spacy
, cython
, pytest
}:

buildPythonPackage rec {
  pname = "neuralcoref}";
  version = "4.0";

  src = fetchPypi {
    inherit pname version;
    sha256 = "23aee7418edf5c2e90b3f9f15931563b07ded8c59de386ae654b403322430ad9";
  };

  propagatedBuildInputs = [
    spacy
    cython
    pytest
  ];

  checkInputs = [
  #  pytest
  ];

  doCheck = false;

  meta = with lib; {
    description = "Neuralcoref: Coreference Resolution in spaCy with Neural Networks";
    homepage = "https://github.com/huggingface/neuralcoref";
    license = licenses.mit;
    maintainers = with maintainers; [ conradmearns ];
  };
}
```

I then tried `nix-build -A neuralcoref` from that directory, but I get the following error.

`error: cannot auto-call a function that has an argument without a default value ('lib')`
