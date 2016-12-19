From: "mikefaille" <mikefaille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: languagetool: desn't work with language other than english.
Date: Mon, 19 Dec 2016 13:51:11 +0000
Message-ID: <21283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21283
X-GitHub-Login: mikefaille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Work with English corrector but not using spanish or french one.
```
java.lang.RuntimeException: java.util.concurrent.ExecutionException: java.lang.UnsatisfiedLinkError: Unable to load library '/tmp/jna8713236742918782736.libhunspell-linux-x86-64.so': Native library (tmp/jna8713236742918782736.libhunspell-linux-x86-64.so) not found in resource path ([file:/nix/store/qmfzxscl7qj4141l1ymnkp281p56jr11-LanguageTool-3.5/share/languagetool.jar])
	at org.languagetool.MultiThreadedJLanguageTool.performCheck(MultiThreadedJLanguageTool.java:176)
	at org.languagetool.JLanguageTool.check(JLanguageTool.java:546)
	at org.languagetool.JLanguageTool.check(JLanguageTool.java:496)
	at org.languagetool.JLanguageTool.check(JLanguageTool.java:492)
	at org.languagetool.gui.LanguageToolSupport.checkText(LanguageToolSupport.java:755)
	at org.languagetool.gui.LanguageToolSupport.access$2200(LanguageToolSupport.java:59)
	at org.languagetool.gui.LanguageToolSupport$RunnableImpl.run(LanguageToolSupport.java:921)
	at java.util.concurrent.Executors$RunnableAdapter.call(Executors.java:511)
	at java.util.concurrent.FutureTask.run(FutureTask.java:266)
	at java.util.concurrent.FutureTask.report(FutureTask.java:122)
	at java.util.concurrent.FutureTask.get(FutureTask.java:192)
	at org.languagetool.MultiThreadedJLanguageTool.performCheck(MultiThreadedJLanguageTool.java:173)
	... 13 more
Caused by: java.lang.UnsatisfiedLinkError: Unable to load library '/tmp/jna8713236742918782736.libhunspell-linux-x86-64.so': Native library (tmp/jna8713236742918782736.libhunspell-linux-x86-64.so) not found in resource path ([file:/nix/store/qmfzxscl7qj4141l1ymnkp281p56jr11-LanguageTool-3.5/share/languagetool.jar])
	at com.sun.jna.NativeLibrary.loadLibrary(NativeLibrary.java:271)
	at com.sun.jna.NativeLibrary.getInstance(NativeLibrary.java:398)
	at com.sun.jna.Library$Handler.<init>(Library.java:147)
	at com.sun.jna.Native.loadLibrary(Native.java:412)
	at com.sun.jna.Native.loadLibrary(Native.java:391)
	at org.languagetool.rules.spelling.hunspell.Hunspell.<init>(Hunspell.java:127)
	at org.languagetool.rules.spelling.hunspell.Hunspell.getInstance(Hunspell.java:68)
	at org.languagetool.rules.spelling.hunspell.Hunspell.getInstance(Hunspell.java:54)
	at org.languagetool.rules.spelling.hunspell.HunspellRule.init(HunspellRule.java:183)
	at org.languagetool.rules.spelling.hunspell.HunspellRule.match(HunspellRule.java:83)
	at org.languagetool.JLanguageTool.checkAnalyzedSentence(JLanguageTool.java:629)
	at org.languagetool.JLanguageTool$TextCheckCallable.call(JLanguageTool.java:976)
	at org.languagetool.JLanguageTool$TextCheckCallable.call(JLanguageTool.java:928)
	at java.util.concurrent.FutureTask.run(FutureTask.java:266)
	... 3 more
```
### Steps to reproduce

- $ languagetool
- Select French
- Saw crash

## Technical details

* System: NixOS: `16.09.git.3414ae5 (Flounder)`
* Nix version: `nix-env (Nix) 1.11.4`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21283
