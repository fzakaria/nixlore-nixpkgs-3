From: "jirkadanek" <jirkadanek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] msbuild: init at 15.6
Date: Tue, 06 Aug 2019 10:40:39 +0000
Message-ID: <43680.c518615594@nixpkgs.nixlore.dev>
In-Reply-To: <43680@nixpkgs.nixlore.dev>
References: <43680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43680#issuecomment-518615594
X-GitHub-Login: jirkadanek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@billksun Let me try to reproduce that for myself. So far, i got this
```bash
$ dotnet new -i "GtkSharp.Template.CSharp"
Getting ready...
  Restore completed in 1.79 sec for /home/jdanek/.templateengine/dotnetcli/v2.2.401/scratch/restore.csproj.
[...]
$ dotnet new gtkapp
The template "Gtk Application" was created successfully.
$ ls                 
MainWindow.cs  MainWindow.glade  Program.cs  project.csproj
$ dotnet run                                                                  

Unhandled Exception: System.TypeInitializationException: The type initializer for 'Gtk.Application' threw an exception. ---> System.DllNotFoundException: Gtk
   at GLibrary.Load(Library library)
   at Gtk.Application..cctor()
   --- End of inner exception stack trace ---
   at Gtk.Application.Init()
   at project.Program.Main(String[] args) in /home/jdanek/project/Program.cs:line 11
dotnet run  4.42s user 0.76s system 68% cpu 7.542 total
```

I run vscode with `code .`, confirm prompt to install omnisharp, I get your OmniSharp error. OK.
