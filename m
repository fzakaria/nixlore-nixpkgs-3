From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: run tests in separate derivation
Date: Thu, 23 Jan 2025 11:03:35 +0000
Message-ID: <26400.c2609513970@nixpkgs.nixlore.dev>
In-Reply-To: <26400@nixpkgs.nixlore.dev>
References: <26400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26400#issuecomment-2609513970
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`buildPythonPackage` could just split in 2 derivations internally, and always return the tested one, unless `doCheck = false`:

```mermaid
flowchart TD
    buildPythonPackage --> build-system --> wheel
    buildPythonPackage --> dep[dependencies, checkInputs, ...] --> tests
    wheel --> tests
    tests -->|the output is just a symlink to wheel.outPath if tests pass| out

```
