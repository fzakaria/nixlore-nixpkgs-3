From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/46] [wip] Various GNOME 3.26 libraries: update
Date: Sun, 05 Nov 2017 10:38:59 +0000
Message-ID: <30371.c341963402@nixpkgs.nixlore.dev>
In-Reply-To: <30371@nixpkgs.nixlore.dev>
References: <30371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30371#issuecomment-341963402
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now things build but unfortunately gnome-shell crashes in the test: https://gist.github.com/dezgeg/4e78fb79c0e039ece97f8b3ca7d04e91

````
machine# [   52.259337] .gnome-shell-wr[1091]: Some code accessed the property 'LIBMUTTER_API_VERSION' on the module 'config'. That property was defined with 'let' or 'const' inside the module. This was previously supported, but is not correct according to the ES6 standard. Any symbols to be exported from a module must be defined with 'var'. The property access will work as previously for the time being, but please fix your code anyway.
machine# [   56.075550] .gnome-shell-wr[1091]: Some code accessed the property 'PopupMenu' on the module 'popupMenu'. That property was defined with 'let' or 'const' inside the module. This was previously supported, but is not correct according to the ES6 standard. Any symbols to be exported from a module must be defined with 'var'. The property access will work as previously for the time being, but please fix your code anyway.
machine# [   56.100632] .gnome-shell-wr[1091]: Some code accessed the property 'ModalDialog' on the module 'modalDialog'. That property was defined with 'let' or 'const' inside the module. This was previously supported, but is not correct according to the ES6 standard. Any symbols to be exported from a module must be defined with 'var'. The property access will work as previously for the time being, but please fix your code anyway.
machine# [   56.113590] .gnome-shell-wr[1091]: Some code accessed the property 'SwitcherPopup' on the module 'switcherPopup'. That property was defined with 'let' or 'const' inside the module. This was previously supported, but is not correct according to the ES6 standard. Any symbols to be exported from a module must be defined with 'var'. The property access will work as previously for the time being, but please fix your code anyway.
machine# [   56.127609] .gnome-shell-wr[1091]: Some code accessed the property 'SwitcherList' on the module 'switcherPopup'. That property was defined with 'let' or 'const' inside the module. This was previously supported, but is not correct according to the ES6 standard. Any symbols to be exported from a module must be defined with 'var'. The property access will work as previously for the time being, but please fix your code anyway.
machine# [   58.914991] .gnome-shell-wr[1091]: Some code accessed the property 'PopupBaseMenuItem' on the module 'popupMenu'. That property was defined with 'let' or 'const' inside the module. This was previously supported, but is not correct according to the ES6 standard. Any symbols to be exported from a module must be defined with 'var'. The property access will work as previously for the time being, but please fix your code anyway.
machine# [   58.965660] .gnome-shell-wr[1091]: Some code accessed the property 'Button' on the module 'panelMenu'. That property was defined with 'let' or 'const' inside the module. This was previously supported, but is not correct according to the ES6 standard. Any symbols to be exported from a module must be defined with 'var'. The property access will work as previously for the time being, but please fix your code anyway.
machine# [   59.020636] .gnome-shell-wr[1091]: JS ERROR: SyntaxError: missing ] after element list @ resource:///org/gnome/shell/ui/messageTray.js:1045
machine# [   59.050886] .gnome-shell-wr[1091]: Execution of main.js threw exception: JS_EvaluateScript() failed
machine# [   59.232939] gnome-session[1009]: gnome-session-binary[1009]: WARNING: App 'org.gnome.Shell.desktop' exited with code 1
machine# [   59.237680] gnome-session-binary[1009]: WARNING: App 'org.gnome.Shell.desktop' exited with code 1
machine# [   66.582111] .gnome-shell-wr[1153]: Some code accessed the property 'LIBMUTTER_API_VERSION' on the module 'config'. That property was defined with 'let' or 'const' inside the module. This was previously supported, but is not correct according to the ES6 standard. Any symbols to be exported from a module must be defined with 'var'. The property access will work as previously for the time being, but please fix your code anyway.
machine# [   71.575259] .gnome-shell-wr[1153]: Some code accessed the property 'PopupMenu' on the module 'popupMenu'. That property was defined with 'let' or 'const' inside the module. This was previously supported, but is not correct according to the ES6 standard. Any symbols to be exported from a module must be defined with 'var'. The property access will work as previously for the time being, but please fix your code anyway.
machine# [   71.758305] .gnome-shell-wr[1153]: Some code accessed the property 'ModalDialog' on the module 'modalDialog'. That property was defined with 'let' or 'const' inside the module. This was previously supported, but is not correct according to the ES6 standard. Any symbols to be exported from a module must be defined with 'var'. The property access will work as previously for the time being, but please fix your code anyway.
machine# [   71.835319] .gnome-shell-wr[1153]: Some code accessed the property 'SwitcherPopup' on the module 'switcherPopup'. That property was defined with 'let' or 'const' inside the module. This was previously supported, but is not correct according to the ES6 standard. Any symbols to be exported from a module must be defined with 'var'. The property access will work as previously for the time being, but please fix your code anyway.
machine# [   71.841823] .gnome-shell-wr[1153]: Some code accessed the property 'SwitcherList' on the module 'switcherPopup'. That property was defined with 'let' or 'const' inside the module. This was previously supported, but is not correct according to the ES6 standard. Any symbols to be exported from a module must be defined with 'var'. The property access will work as previously for the time being, but please fix your code anyway.
machine# [   73.988601] .gnome-shell-wr[1153]: Some code accessed the property 'PopupBaseMenuItem' on the module 'popupMenu'. That property was defined with 'let' or 'const' inside the module. This was previously supported, but is not correct according to the ES6 standard. Any symbols to be exported from a module must be defined with 'var'. The property access will work as previously for the time being, but please fix your code anyway.
machine# [   74.093240] .gnome-shell-wr[1153]: Some code accessed the property 'Button' on the module 'panelMenu'. That property was defined with 'let' or 'const' inside the module. This was previously supported, but is not correct according to the ES6 standard. Any symbols to be exported from a module must be defined with 'var'. The property access will work as previously for the time being, but please fix your code anyway.
machine# [   74.177824] .gnome-shell-wr[1153]: JS ERROR: SyntaxError: missing ] after element list @ resource:///org/gnome/shell/ui/messageTray.js:1045
machine# [   74.257902] .gnome-shell-wr[1153]: Execution of main.js threw exception: JS_EvaluateScript() failed
machine# [   74.324157] gnome-session[1009]: gnome-session-binary[1009]: WARNING: App 'org.gnome.Shell.desktop' exited with code 1
machine# [   74.342512] gnome-session[1009]: gnome-session-binary[1009]: WARNING: App 'org.gnome.Shell.desktop' respawning too quickly
machine# [   74.351724] gnome-session-binary[1009]: Unrecoverable failure in required component org.gnome.Shell.desktop
machine# [   74.382590] gnome-session-binary[1009]: WARNING: App 'org.gnome.Shell.desktop' exited with code 1
machine# [   74.409590] gnome-session-binary[1009]: WARNING: App 'org.gnome.Shell.desktop' respawning too quickly

````
