From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inclusion of tests in Python package installations is causing collisions
Date: Tue, 03 Mar 2020 00:02:00 +0000
Message-ID: <81482.c593691405@nixpkgs.nixlore.dev>
In-Reply-To: <81482@nixpkgs.nixlore.dev>
References: <81482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81482#issuecomment-593691405
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the case of `tomlkit`, specifically, it's using poetry, with the following configuration:
```toml
packages = [
    {include = "tomlkit"},
    {include = "tests", format = "sdist"}
]
```

This appears to be poetry's [officially documented approach](https://python-poetry.org/docs/pyproject/#packages) for including tests in the sdist tarball, and the resultant generated `setup.py` in the sdist tarball includes:
```python
packages = \
['tests', 'tomlkit']
```

So I suspect we'd see this with a lot of poetry packages.
