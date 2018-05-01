From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goxel: 0.7.3 -> 0.8.0
Date: Tue, 01 May 2018 07:43:15 +0000
Message-ID: <39768.c385618182@nixpkgs.nixlore.dev>
In-Reply-To: <39768@nixpkgs.nixlore.dev>
References: <39768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39768#issuecomment-385618182
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just noticed goxel still creates imgui.ini in the current working directory. This can be disabled with

```patch
diff --git a/src/gui.cpp b/src/gui.cpp
index 9b7236c..a8a11b2 100644
--- a/src/gui.cpp
+++ b/src/gui.cpp
@@ -314,6 +314,8 @@ static void init_ImGui(const inputs_t *inputs)
     ImGuiIO& io = ImGui::GetIO();
     io.DeltaTime = 1.0f/60.0f;

+    io.IniFilename = NULL;
+
     io.KeyMap[ImGuiKey_Tab]         = KEY_TAB;
     io.KeyMap[ImGuiKey_LeftArrow]   = KEY_LEFT;
     io.KeyMap[ImGuiKey_RightArrow]  = KEY_RIGHT;
```

It can either be fixed right in this PR, or I'll PR this patch after this one is merged.
