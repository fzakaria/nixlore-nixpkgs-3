From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] linphone: 3.12.0 -> unstable-2020-03-06
Date: Tue, 24 Mar 2020 18:42:11 +0000
Message-ID: <82939.c603437879@nixpkgs.nixlore.dev>
In-Reply-To: <82939@nixpkgs.nixlore.dev>
References: <82939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82939#issuecomment-603437879
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got the install phase working by writing my own install phase which just picks some files and copies them under `$out`. Then it built but I needed to fix Qt wrapping.

Now, running the compiled linphone produces:

```
"The application's location is not correct: You have to put your 'bin/' folder next to 'lib/' folder."
[20:36:44:171][0x2141eb0][Info]"Starting Linphone (bin: linphone)"
[20:36:44:171][0x2141eb0][Info]"Use locale: en_US"
[20:36:44:194][0x2141eb0][Info]"Running app..."
[20:36:44:194][0x2141eb0][Warning]"The application's location is not correct: You have to put your 'bin/' folder next to 'lib/' folder."
[20:36:44:195][0x26f2c80][Info]"Launch async core creation."
[20:36:44:195][0x26f2c80][Warning]"The application's location is not correct: You have to put your 'bin/' folder next to 'lib/' folder."
[20:36:44:195][0x26f2c80][Warning]"The application's location is not correct: You have to put your 'bin/' folder next to 'lib/' folder."
[20:36:44:195][0x26f2c80][Warning]"The application's location is not correct: You have to put your 'bin/' folder next to 'lib/' folder."
[20:36:44:197][0x2141eb0][Info]"Activated selectors:" ("custom", "en_US", "unix", "linux", "nixos")
[20:36:44:197][0x2141eb0][Info]"Registering types..."
[20:36:44:197][0x2141eb0][Info]"Registering shared types..."
[20:36:44:197][0x2141eb0][Info]"Registering tool types..."
[20:36:44:197][0x2141eb0][Info]"Registering shared tool types..."
[20:36:44:237][0x2141eb0][Info]"Loading main view..."
Aborted (core dumped)
```

I then tried just creating empty `lib` directory under `$out` (there were no lib files nor directories in the build directory or any of its subdirectories recursively). That removes those warnings but still aborts (core dumped) similarly. Need to continue on this later again.. But I don't have many ideas how to debug this as those messages don't give me a lot of information..

(Also, need to fix the path in the resulting linphone.desktop file as it points to the executable under the build directory - I thought nix builder automatically fixes these..)
