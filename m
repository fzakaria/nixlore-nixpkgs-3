From: "aljce" <aljce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Grafana phantomjs png rendering failure.
Date: Fri, 22 Jul 2016 19:26:11 +0000
Message-ID: <17182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17182
X-GitHub-Login: aljce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When asking grafana to render a graph to a [png](http://docs.grafana.org/reference/sharing/) using a minimal grafana set up (see below) it errors with:

``` sh
Server side error :(
Failed to render to png
```

When checking `journalclt` I get the following error:

``` sh
Jul 22 19:12:01 grafana grafana-server[268]: 2016/07/22 19:12:01 [render.go:41 RenderToPng()] [E] Failed to render to png:
 fork/exec /var/lib/grafana/vendor/phantomjs/phantomjs: no such file or directory                                        

```
### Steps to reproduce
1. Add this to your configuration.nix and rebuild

``` nix
services.grafana.enable = true;
```
1. Go to localhost:3000 in your browser
2. Click the button in the top right corner named [Home]
3. Click the button labeled [+ New]
4. Build a graph by clicking [Add Panel] -> [Graph]
5. Leave the graph editor by clicking back to dashboard
6. Click on the title of the graph until a pop up box appears. Then click [Share]
7. Click the button [Direct Link Rendered Image] in the pop up that appears. 
## Extra Info

When searching through the issues on grafana's github page I came across the follwing issues
1. [windows specific](https://github.com/grafana/grafana/issues/3657)
2. [macos specific](https://github.com/grafana/grafana/issues/2662)
The common theme is that these platforms aren't standard linux machines and they build grafana from source. In both of those issues they close them by saying we need to have a phantomjs binary in `/var/lib/grafana/vendor/phantomjs` when building from source. When looking at the [default.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/monitoring/grafana/default.nix) for grafana any mention of phantomjs is missing. I would submit a pr adding in phantomjs to the default.nix but I know next to nothing about how golang or how go builds. 
## Technical details
- System: (16.09pre85931.125ffff)
- Nix version: (1.11.2)
- Nixpkgs version: (16.09pre85931.125ffff)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17182
