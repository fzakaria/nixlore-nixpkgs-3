From: "GTrunSec" <GTrunSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-airflow: Export PYTHONPATH in wrapper for gunicorn processes
Date: Tue, 12 May 2020 02:35:32 +0000
Message-ID: <87620.c627072197@nixpkgs.nixlore.dev>
In-Reply-To: <87620@nixpkgs.nixlore.dev>
References: <87620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87620#issuecomment-627072197
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 87620` [1](https://github.com/Mic92/nixpkgs-review)
> 
> 1 package failed to build:
> 
> - python38Packages.apache-airflow
> 1 package built:

The airflow does not support python 3.8

official ref: Both versions are currently incompatible with Python 3.8 due to a known compatibility issue with a dependent library

Also, we still need to solve some dependent libraries. https://github.com/apache/airflow/blob/master/requirements/requirements-python3.7.txt
