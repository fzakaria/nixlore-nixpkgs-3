From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tor-browser-bundle: update license to free
Date: Wed, 11 Jul 2018 22:00:12 +0000
Message-ID: <43391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43391
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The Tor Browser Bundle [is free software under various licenses](https://www.torproject.org/docs/faq.html.en#DistributingTor):

<blockquote>
    <h3>Can I distribute
Tor? <#DistributingTor></h3>

    Yes.

    The Tor software is free software <https://www.fsf.org/>. This
    means we give you the rights to redistribute the Tor software, either
    modified or unmodified, either for a fee or gratis. You don't have to
    ask us for specific permission.

    However, if you want to redistribute the Tor software you must follow our
    LICENSE <https://gitweb.torproject.org/tor.git/plain/LICENSE>.
    Essentially this means that you need to include our LICENSE file along
    with whatever part of the Tor software you're distributing.

    Most people who ask us this question don't want to distribute just the
    Tor software, though. They want to distribute the Tor Browser <../projects/torbrowser.html.en>. This includes Firefox
    Extended Support Release <https://www.mozilla.org/en-US/firefox/organizations/>, and the NoScript and HTTPS-Everywhere
    extensions. You will need to follow the license for those programs as
    well. Both of those Firefox extensions are distributed under
    the GNU General
    Public License <https://www.fsf.org/licensing/licenses/gpl.html>, while Firefox ESR is released under the Mozilla Public
    License. The simplest way to obey their licenses is to include the source
    code for these programs everywhere you include the bundles themselves.

    Also, you should make sure not to confuse your readers about what Tor is,
    who makes it, and what properties it provides (and doesn't provide). See
    our trademark FAQ <../docs/trademark-faq.html.en> for details.

</blockquote>

tor-browser-bundle-bin is [already](https://github.com/NixOS/nixpkgs/blob/ee9eeea63a7764c0ded898982d4cfb091fb0d342/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix#L408)  marked as licenses.free, so it doesn't really make sense that this one is marked as unfree.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/43391
base-commit: ee9eeea63a7764c0ded898982d4cfb091fb0d342
