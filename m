From: "other-mickk" <other-mickk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sphinx dependency interferes with local, non-installed sphinxcontrib packages
Date: Tue, 12 Sep 2017 03:11:13 +0000
Message-ID: <29260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29260
X-GitHub-Login: other-mickk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The [Sphinx](http://www.sphinx-doc.org/en/stable/) documentation system comes with extension support. Third-party extensions don't need to by installed by the user in order to be used, they can instead by placed locally and found by the Python runtime ([from the docs](http://www.sphinx-doc.org/en/stable/ext/thirdparty.html)). This is convenient for building documentation on other systems: ship the extension with the software that is being documented, no installation required.

I used to be able to build a Sphinx project of my own using a third-party extension before, but now I end up with the following Sphinx error:

```text
Extension error:
Could not import extension sphinxcontrib.fulltoc (exception: No module named 'sphinxcontrib.fulltoc')
```

### Steps to reproduce

(Roughly speaking.)

- put a third-party extension (in my case I'm using [`sphinxcontrib-fulltoc`](https://github.com/sphinxcontrib/sphinxcontrib-fulltoc)) somewhere *without* installing it either purely or impurely.
- create a Sphinx project making sure `conf.py` is set-up as per [the official instructions](http://www.sphinx-doc.org/en/stable/ext/thirdparty.html) to find this third-party extension
- drop into `nix-shell -p python36.setuptools python36.sphinx` and try to build the docs

### Likely cause

d58e1f1c7b3e955d3ee1194ea96c574338b47b97 added the sphinxcontrib-websupport extension as a dependency to Sphinx. (Meanwhile sphinxcontrib-websupport was itself added to nixpkgs with 7726a1ec25854e85aee988111fae83d767a5b179.)

My understanding is that in the Sphinx ecosystem `sphinxcontrib` is meant to be a namespace package--both `sphinxcontrib-websupport` and `sphinxcontrib-fulltoc` provide their functionality as `sphinxcontrib.websupport` and `sphinxcontrib.fulltoc` modules respectively. Because Sphinx is a relatively long-lived project targeting both Python 2 and Python 3 its ecosystem uses `pkg_resources`-style namespace packages.

Because of its dependency, installing `python36Packages.sphinx` does a Nixified `setuptools`-style installation of `sphinxcontrib-websupport`. At this point `setuptools` turns the `pkg_resources`-style namespace package into a PEP 420-style namespace package. This is incompatible with the `pkg_resources`-style namespace package that is found at runtime in the local third-party extension, and this incompatibility is enforced by the interpreter starting from CPython 3.6.

That setuptools turns one kind of namespace package into another is possibly a bug:

- [the python issue](https://bugs.python.org/issue29144)
- [the setuptools issue](https://github.com/pypa/setuptools/issues/1097)

As a workaround I've changed my local copy of `sphinxcontrib-fulltoc` to use a PEP 420-style namespace package.

## Technical details

* System: NixOS 18.03pre115134.d6f9c0b353 (Impala)
* Nix version: nix-env (Nix) 1.11.14
* Nixpkgs version: 18.03pre115134.d6f9c0b353
* Sandboxing enabled: no

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29260
