From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wrapPythonProgram: use site.addsitedir instead of PYTHONPATH
Date: Tue, 16 Aug 2016 15:13:36 +0000
Message-ID: <17749.c240133671@nixpkgs.nixlore.dev>
In-Reply-To: <17749@nixpkgs.nixlore.dev>
References: <17749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17749#issuecomment-240133671
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ipython` is certainly one case where you wouldn't want an executable to set their own (complete) pythonpath. But they're in the minority for sure... maybe an opt-in pythonpath prefix would be better? It would be simple to make it an option in buildPythonPackage.

EDIT: there's also nosetests... seems like really the question is, is whatever executable that's being run meant to interact with a python environment, or is it just meant to be a self-contained executable?
