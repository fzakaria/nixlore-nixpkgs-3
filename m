From: "Yash Raj Bharti" <43868318+yashrajbharti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Ackerman function
Date: Sat, 27 Oct 2018 00:44:44 +0000
Message-ID: <49203.patch.7b1b56d54b68@nixpkgs.nixlore.dev>
In-Reply-To: <49203@nixpkgs.nixlore.dev>
References: <49203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49203/commits/7b1b56d54b68351f34021b6c9d7f2be141ea217a
X-GitHub-Login: yashrajbharti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Help us understand recursion better!
---
 Contributor.md | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 Contributor.md

diff --git a/Contributor.md b/Contributor.md
new file mode 100644
index 000000000000..97ba719ca1d8
--- /dev/null
+++ b/Contributor.md
@@ -0,0 +1,31 @@
+# A code that might end up your computer's memory
+# Ackerman function
+SOURCE CODE : :
+```c
+/* C Program to implement Ackermann function using recursion */
+
+#include<stdio.h>
+int A(int m, int n);
+
+main()
+{
+	int m,n;
+	printf("Enter two numbers :: \n");
+	scanf("%d%d",&m,&n);
+	printf("\nOUTPUT :: %d\n",A(m,n));
+}
+
+int A(int m, int n)
+{
+	if(m==0)
+		return n+1;
+	else if(n==0)
+		return A(m-1,1);
+	else
+		return A(m-1,A(m,n-1));
+}
+```
+
+>we may notice the use of Ackerman  
+>in minimum spanning trees  
+>and disjoint set forest construction. 
