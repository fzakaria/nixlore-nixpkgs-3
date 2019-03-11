From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Usability(?)/interfaces: setting a phase should not clear calls to pre- and post- hooks
Date: Mon, 11 Mar 2019 01:05:35 +0000
Message-ID: <57323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57323
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just wasted some time on this, "I assumed" setting a phase would mean it's pre- and post- hooks still get run, but apparently they don't and you have to call them manually. I propose that my assumed behavior makes more sense and would be more intuitive.

This is the case for a lot of python packages at least, for example:
https://github.com/NixOS/nixpkgs/blob/49dcf7be625ea919d3201dc4d78207f258b903ef/pkgs/development/python-modules/py-cpuinfo/default.nix#L22-L26

The phases other than checkPhase seem to fare similarly.

(I don't have any good ideas, but if one wants a proposal; I say keep preCheck and postCheck as they are, call the middle part checkPhase, and wrap the whole thing in checkPhaseFrame or checkPhaseWrapper or Bracket or something like that. Of course sadly this might require trawling through nixpkgs fixing things somehow expecting the semantics of the old schema?)

PS: I feel like there should be an issue for this already but I didn't see one?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57323
