From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Wed, 23 Dec 2026 22:32:35 +0000
Message-ID: <552103.c8011414443@nixpkgs.nixlore.dev>
In-Reply-To: <552103@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#issuecomment-8011414443
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use the module at the state of this PR and can partly confirm @narobin's observation. With 08a36c1 I only reproduced the case without provision.urls, namely on the generated script: its loop then runs over an empty list, so that the start of stalwart-provision.service never comes to an end and nixos-rebuild switch waits for it. That an unreachable server without the patch has the same effect, I only read in the code, I did not try it. The timeout option does already exist, but it is null by default, so without an upper limit.

Locally I have a patch that changes four things: an assertion fails if urls is empty, timeout gets the default 300 instead of null, a single connection attempt takes at most 5 s, and the log message names the URLs that were tried.

With this patch I tested two cases in a VM with timeout = 20. If the URL is not reachable, the unit fails instead of hanging. With one dead and one working URL, the provisioning goes through via the second one. I did not test the full 300 s, nixpkgs' own tests, and the most recently changed log message in the VM.

My own setup was not affected, because urls and timeout = 300 are set there. If there is interest, I am happy to provide the patch as a suggestion or commit.

Translated from German with Claude; the patch and the tests were made with Claude Code.

German original
Ich nutze das Modul auf diesem PR-Stand und kann narobins Beobachtung teilweise bestätigen. Nachgestellt habe ich mit 08a36c1 nur den Fall ohne provision.urls, und zwar am erzeugten Skript: Dessen Schleife läuft dann über eine leere Liste, sodass der Start von stalwart-provision.service nie zum Ende kommt und nixos-rebuild switch darauf wartet. Dass ein nicht erreichbarer Server ohne Patch dasselbe bewirkt, habe ich nur im Code nachgelesen, nicht ausprobiert. Die Option timeout gibt es zwar schon, sie steht aber standardmäßig auf null, also ohne Obergrenze.

Lokal habe ich einen Patch, der vier Dinge ändert: Eine Assertion schlägt fehl, wenn urls leer ist, timeout bekommt den Default 300 statt null, ein einzelner Verbindungsversuch dauert höchstens 5 s, und die Log-Meldung nennt die versuchten URLs.

Mit diesem Patch habe ich in einer VM mit timeout = 20 zwei Fälle getestet. Ist die URL nicht erreichbar, schlägt die Unit fehl, statt zu hängen. Bei einer toten und einer funktionierenden URL läuft die Provisionierung über die zweite durch. Nicht getestet habe ich die vollen 300 s, die nixpkgs-eigenen Tests und die zuletzt geänderte Log-Meldung in der VM.

Mein eigenes Setup war nicht betroffen, weil dort urls und timeout = 300 gesetzt sind. Bei Interesse stelle ich den Patch gern als Suggestion oder Commit bereit.
