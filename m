From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox GUI unresponsive
Date: Thu, 25 Oct 2018 01:40:09 +0000
Message-ID: <49039.c432883837@nixpkgs.nixlore.dev>
In-Reply-To: <49039@nixpkgs.nixlore.dev>
References: <49039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49039#issuecomment-432883837
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebooted and it worked. I suspect this might be linked with if I rebuild or not (and I often run nixos-rebuild). I will pay more attention.

In a successful run I see
```
$ firefox -ProfileManager                                                                                                                                         
(firefox:2072): Gtk-WARNING **: 09:35:21.178: Theme parsing error: <data>:1:34: Expected ')' in color definition

(firefox:2072): Gtk-WARNING **: 09:35:21.178: Theme parsing error: <data>:1:77: Expected ')' in color definition
JavaScript error: jar:file:///nix/store/1w135hy8rglnzhaa382vdm7yfjzzq165-firefox-unwrapped-62.0.3/lib/firefox/omni.ja!/components/XULStore.js, line 65: Error: Can't find profile directory.

(firefox:2072): Gtk-WARNING **: 09:35:22.910: Theme parsing error: <data>:1:34: Expected ')' in color definition


(firefox:2072): Gtk-WARNING **: 09:35:22.910: Theme parsing error: <data>:1:77: Expected ')' in color definition
JavaScript warning: moz-extension://af1b6d11-18d3-47d9-8192-40b947982f84/js/omega_target.min.js, line 4906: unreachable code after return statement
JavaScript warning: moz-extension://af1b6d11-18d3-47d9-8192-40b947982f84/js/omega_target.min.js, line 4906: unreachable code after return statement
JavaScript error: moz-extension://b9f363a5-0d6d-4e9c-b556-8b24b812f399/common/tree.js, line 572: Error: Could not establish connection. Receiving end does not exist.
JavaScript error: moz-extension://b9f363a5-0d6d-4e9c-b556-8b24b812f399/common/tree.js, line 323: Error: Could not establish connection. Receiving end does not exist.
JavaScript error: http://www.lefigaro.fr/, line 188: ReferenceError: FigAnalytics is not defined
Log warning: The log 'Services.Common.RESTRequest' is configured to use the preference 'services.common.log.logger.rest.request' - you must adjust the level by setting this preference, not by using the level setter
JavaScript error: https://a.f1g.fr/flive/static/loop-widget/bundle.js, line 1: ReferenceError:
```
The error to check for might be then `WARNING: pipe error: Broken pipe:`
